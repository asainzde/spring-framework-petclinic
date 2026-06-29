/*
 * Copyright 2002-2022 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package org.springframework.samples.petclinic.web;

import org.springframework.samples.petclinic.model.Owner;
import org.springframework.samples.petclinic.model.Pet;
import org.springframework.samples.petclinic.model.PetType;
import org.springframework.samples.petclinic.service.ClinicService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;

import java.io.IOException;
import java.util.Collection;

/**
 * @author Juergen Hoeller
 * @author Ken Krebs
 * @author Arjen Poutsma
 */
@Controller
@RequestMapping("/owners/{ownerId}")
public class PetController {

    private static final String VIEWS_PETS_CREATE_OR_UPDATE_FORM = "pets/createOrUpdatePetForm";
    private static final long MAX_PHOTO_SIZE = 1_048_576L;

    private final ClinicService clinicService;

    public PetController(ClinicService clinicService) {
        this.clinicService = clinicService;
    }

    @ModelAttribute("types")
    public Collection<PetType> populatePetTypes() {
        return this.clinicService.findPetTypes();
    }

    @ModelAttribute("owner")
    public Owner findOwner(@PathVariable("ownerId") int ownerId) {
        return this.clinicService.findOwnerById(ownerId);
    }

    @InitBinder("owner")
    public void initOwnerBinder(WebDataBinder dataBinder) {
        dataBinder.setDisallowedFields("id");
    }

    @InitBinder("pet")
    public void initPetBinder(WebDataBinder dataBinder) {
        dataBinder.setValidator(new PetValidator());
        // Prevent Spring from trying to bind the multipart 'photo' field directly onto Pet.photo (byte[]);
        // photo bytes are applied manually in the controller after validation.
        dataBinder.setDisallowedFields("photo", "photoContentType");
    }

    @GetMapping(value = "/pets/new")
    public String initCreationForm(Owner owner, ModelMap model) {
        Pet pet = new Pet();
        owner.addPet(pet);
        model.put("pet", pet);
        return VIEWS_PETS_CREATE_OR_UPDATE_FORM;
    }

    @PostMapping(value = "/pets/new")
    public String processCreationForm(Owner owner, @Valid Pet pet, BindingResult result, ModelMap model,
                                      @RequestParam(value = "photo", required = false) MultipartFile photo,
                                      @RequestParam(value = "removePhoto", required = false, defaultValue = "false") boolean removePhoto)
            throws IOException {
        if (StringUtils.hasLength(pet.getName()) && pet.isNew() && owner.getPet(pet.getName(), true) != null) {
            result.rejectValue("name", "duplicate", "already exists");
        }
        applyPhotoToModel(pet, photo, removePhoto, result);
        if (result.hasErrors()) {
            model.put("pet", pet);
            return VIEWS_PETS_CREATE_OR_UPDATE_FORM;
        }

        owner.addPet(pet);
        this.clinicService.savePet(pet);
        return "redirect:/owners/{ownerId}";
    }

    @GetMapping(value = "/pets/{petId}/edit")
    public String initUpdateForm(@PathVariable("petId") int petId, ModelMap model) {
        Pet pet = this.clinicService.findPetById(petId);
        model.put("pet", pet);
        return VIEWS_PETS_CREATE_OR_UPDATE_FORM;
    }

    @PostMapping(value = "/pets/{petId}/edit")
    public String processUpdateForm(@Valid Pet pet, BindingResult result, Owner owner, ModelMap model,
                                    @RequestParam(value = "photo", required = false) MultipartFile photo,
                                    @RequestParam(value = "removePhoto", required = false, defaultValue = "false") boolean removePhoto)
            throws IOException {
        if (removePhoto) {
            pet.setPhoto(null);
            pet.setPhotoContentType(null);
        } else {
            applyPhotoToModel(pet, photo, false, result);
        }
        if (result.hasErrors()) {
            model.put("pet", pet);
            return VIEWS_PETS_CREATE_OR_UPDATE_FORM;
        }

        owner.addPet(pet);
        this.clinicService.savePet(pet);
        return "redirect:/owners/{ownerId}";
    }

    /**
     * Serves the binary photo for a pet via GET /pets/{petId}/photo.
     * Returns 404 if the pet doesn't exist or has no photo.
     */
    @GetMapping("/pets/{petId}/photo")
    public void servePhoto(@PathVariable("petId") int petId, HttpServletResponse response) throws IOException {
        Pet pet;
        try {
            pet = this.clinicService.findPetById(petId);
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        byte[] photo = pet.getPhoto();
        if (photo == null || photo.length == 0) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        String contentType = pet.getPhotoContentType();
        if (contentType == null) {
            contentType = "application/octet-stream";
        }
        response.setContentType(contentType);
        response.setContentLength(photo.length);
        response.getOutputStream().write(photo);
    }

    /**
     * Validates and applies an uploaded photo to the pet model.
     * Skipped when the file is empty (no upload).
     */
    private void applyPhotoToModel(Pet pet, MultipartFile photo, boolean removePhoto, BindingResult result)
            throws IOException {
        if (removePhoto) {
            pet.setPhoto(null);
            pet.setPhotoContentType(null);
            return;
        }
        if (photo == null || photo.isEmpty()) {
            return;
        }
        String contentType = photo.getContentType();
        if (!"image/jpeg".equals(contentType) && !"image/png".equals(contentType)) {
            result.rejectValue("photo", "invalidType", "Only JPEG and PNG images are allowed.");
            return;
        }
        if (photo.getSize() > MAX_PHOTO_SIZE) {
            result.rejectValue("photo", "tooLarge", "Photo must not exceed 1 MB.");
            return;
        }
        pet.setPhoto(photo.getBytes());
        pet.setPhotoContentType(contentType);
    }

}
