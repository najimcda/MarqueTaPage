package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BorrowedRequest;
import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.entities.EnumBorrowStatus;
import com.marquetapage.Backend.repositories.BorrowedRepository;
import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDate;
import java.util.List;

@Service
@AllArgsConstructor
public class IBorrowedServiceImpl implements IBorrowedService {
  private final BorrowedRepository borrowedRepository;
  private final IUserService userService;


  @Override
  public List<Borrowed> getCollection() {
    return borrowedRepository.findByUserAndReturnDateIsNullOrderByDueDateAsc(
      userService.getCurrentUser());
  }

  @Override
  public Borrowed get(Long id) {
    return borrowedRepository.findByIdAndUser(id, userService.getCurrentUser())
      .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
  }

  @Override
  public Borrowed create(BorrowedRequest dto) {
    validateDates(dto);
    Borrowed borrowed = new Borrowed();
    borrowed.setUser(userService.getCurrentUser());
    borrowed.setStatus(EnumBorrowStatus.BORROWED.getValue());
    return fill(borrowed, dto);
  }

  @Override
  public Borrowed update(Long id, BorrowedRequest dto) {
    validateDates(dto);
    return fill(get(id), dto);
  }

  @Override
  public Borrowed giveBack(Long id) {
    Borrowed borrowed = get(id);
    if (borrowed.getReturnDate() != null)
      throw new ResponseStatusException(HttpStatus.CONFLICT, "Déjà rendu");
    borrowed.setReturnDate(LocalDate.now());
    borrowed.setStatus(EnumBorrowStatus.RETURNED.getValue());
    return borrowedRepository.save(borrowed);
  }

  @Override
  public List<Borrowed> upcoming() {
    return borrowedRepository.findByUserAndReturnDateIsNullAndDueDateLessThanEqual(
      userService.getCurrentUser(), LocalDate.now().plusDays(3));
  }

  private Borrowed fill(Borrowed borrowed, BorrowedRequest dto) {
    borrowed.setTitle(dto.title());
    borrowed.setAuthor(dto.author());
    borrowed.setBorrowDate(dto.borrowDate());
    borrowed.setDueDate(dto.dueDate());
    return borrowedRepository.save(borrowed);
  }

  private void validateDates(BorrowedRequest dto) {
    if (dto.dueDate().isBefore(dto.borrowDate()))
      throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
        "La date de retour prévue précède la date d'emprunt");
  }
}
