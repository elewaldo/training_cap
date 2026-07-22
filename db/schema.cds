namespace training;

entity Authors {
    key ID : UUID;
    name   : String(100);

    books  : Composition of many Books
             on books.author = $self;
}

entity Books {
    key ID    : UUID;
    title     : String(200);
    stock     : Integer;

    author    : Association to Authors;
}