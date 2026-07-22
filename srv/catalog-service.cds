using training as db from '../db/schema';

service CatalogService {
    entity Authors as projection on db.Authors;
    entity Books   as projection on db.Books{
        *,
        virtual null as available : Boolean
    };
}