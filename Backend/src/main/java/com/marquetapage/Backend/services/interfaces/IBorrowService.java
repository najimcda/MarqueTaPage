package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BorrowedRequest;
import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.services.interfaces.dao.ICollection;
import com.marquetapage.Backend.services.interfaces.dao.ICreate;
import com.marquetapage.Backend.services.interfaces.dao.IGetItem;
import com.marquetapage.Backend.services.interfaces.dao.IUpdate;

public interface IBorrowService extends
ICollection<Borrowed>,
IGetItem<Borrowed>,
ICreate<Borrowed, BorrowedRequest>,
IUpdate<Borrowed, BorrowedRequest>
{

}
