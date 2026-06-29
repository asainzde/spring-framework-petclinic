package org.springframework.samples.petclinic.web;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import jakarta.servlet.http.HttpServletRequest;

@ControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger logger = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    @ExceptionHandler(Exception.class)
    public ModelAndView handleException(HttpServletRequest request, Exception ex) {
        logger.error("Unhandled exception in {} {}", request.getMethod(), request.getRequestURI(), ex);
        ModelAndView mav = new ModelAndView("exception");
        mav.setStatus(HttpStatus.INTERNAL_SERVER_ERROR);
        mav.addObject("exception", ex);
        return mav;
    }
}
