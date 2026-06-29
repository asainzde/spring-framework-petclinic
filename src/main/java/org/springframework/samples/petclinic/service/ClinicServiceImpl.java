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
package org.springframework.samples.petclinic.service;

import java.util.Collection;

import io.opentelemetry.instrumentation.annotations.WithSpan;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.samples.petclinic.model.Owner;
import org.springframework.samples.petclinic.model.Pet;
import org.springframework.samples.petclinic.model.PetType;
import org.springframework.samples.petclinic.model.Vet;
import org.springframework.samples.petclinic.model.Visit;
import org.springframework.samples.petclinic.repository.OwnerRepository;
import org.springframework.samples.petclinic.repository.PetRepository;
import org.springframework.samples.petclinic.repository.VetRepository;
import org.springframework.samples.petclinic.repository.VisitRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Mostly used as a facade for all Petclinic controllers
 * Also a placeholder for @Transactional and @Cacheable annotations
 *
 * @author Michael Isvy
 */
@Service
public class ClinicServiceImpl implements ClinicService {

    private static final Logger logger = LoggerFactory.getLogger(ClinicServiceImpl.class);

    private final PetRepository petRepository;
    private final VetRepository vetRepository;
    private final OwnerRepository ownerRepository;
    private final VisitRepository visitRepository;

    public ClinicServiceImpl(PetRepository petRepository, VetRepository vetRepository, OwnerRepository ownerRepository, VisitRepository visitRepository) {
        this.petRepository = petRepository;
        this.vetRepository = vetRepository;
        this.ownerRepository = ownerRepository;
        this.visitRepository = visitRepository;
    }

    @Override
    @Transactional(readOnly = true)
    @WithSpan("ClinicService.findPetTypes")
    public Collection<PetType> findPetTypes() {
        return petRepository.findPetTypes();
    }

    @Override
    @Transactional(readOnly = true)
    @WithSpan("ClinicService.findOwnerById")
    public Owner findOwnerById(int id) {
        logger.debug("Finding owner by ID: {}", id);
        return ownerRepository.findById(id);
    }

    @Override
    @Transactional(readOnly = true)
    @WithSpan("ClinicService.findOwnerByLastName")
    public Collection<Owner> findOwnerByLastName(String lastName) {
        logger.debug("Finding owners by last name: {}", lastName);
        Collection<Owner> owners = ownerRepository.findByLastName(lastName);
        logger.info("Found {} owner(s) with last name: {}", owners.size(), lastName);
        return owners;
    }

    @Override
    @Transactional
    @WithSpan("ClinicService.saveOwner")
    public void saveOwner(Owner owner) {
        logger.info("Saving owner: {} {}", owner.getFirstName(), owner.getLastName());
        ownerRepository.save(owner);
        logger.debug("Owner saved successfully with ID: {}", owner.getId());
    }


    @Override
    @Transactional
    @WithSpan("ClinicService.saveVisit")
    public void saveVisit(Visit visit) {
        logger.info("Saving visit for pet: {}", visit.getPet() != null ? visit.getPet().getName() : "unknown");
        visitRepository.save(visit);
        logger.debug("Visit saved successfully with ID: {}", visit.getId());
    }


    @Override
    @Transactional(readOnly = true)
    @WithSpan("ClinicService.findPetById")
    public Pet findPetById(int id) {
        logger.debug("Finding pet by ID: {}", id);
        return petRepository.findById(id);
    }

    @Override
    @Transactional
    @WithSpan("ClinicService.savePet")
    public void savePet(Pet pet) {
        logger.info("Saving pet: {}", pet.getName());
        petRepository.save(pet);
        logger.debug("Pet saved successfully with ID: {}", pet.getId());
    }

    @Override
    @Transactional(readOnly = true)
    @Cacheable(value = "vets")
    @WithSpan("ClinicService.findVets")
    public Collection<Vet> findVets() {
        logger.debug("Finding all vets (cacheable)");
        Collection<Vet> vets = vetRepository.findAll();
        logger.info("Retrieved {} vet(s)", vets.size());
        return vets;
    }

	@Override
	@WithSpan("ClinicService.findVisitsByPetId")
	public Collection<Visit> findVisitsByPetId(int petId) {
		return visitRepository.findByPetId(petId);
	}


}
