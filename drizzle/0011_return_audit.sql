-- Records who closed each loan and how: return_method is 'scan' when the borrower scanned the copy
-- and 'admin' when an admin returned it from the borrowed-books page. Loans returned before this
-- migration keep both columns null, since how they were returned was never recorded.
ALTER TABLE "borrowed_books" ADD COLUMN "returned_by" integer;--> statement-breakpoint
ALTER TABLE "borrowed_books" ADD COLUMN "return_method" text;--> statement-breakpoint
ALTER TABLE "borrowed_books" ADD CONSTRAINT "borrowed_books_returned_by_fkey" FOREIGN KEY ("returned_by") REFERENCES "public"."library_users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "borrowed_books" ADD CONSTRAINT "borrowed_books_return_method_check" CHECK (return_method IN ('scan', 'admin'));--> statement-breakpoint
ALTER TABLE "borrowed_books" ADD CONSTRAINT "borrowed_books_return_details_check" CHECK (returned_at IS NOT NULL OR (returned_by IS NULL AND return_method IS NULL));