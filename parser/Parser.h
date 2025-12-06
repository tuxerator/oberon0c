/*
 * Parser of the Oberon-0 compiler.
 *
 * Created by Michael Grossniklaus on 2/2/18.
 */

#ifndef OBERON0C_PARSER_H
#define OBERON0C_PARSER_H

#include "parser/ast/SimpleExprNode.h"
#include "scanner/Scanner.h"
#include "scanner/Token.h"
#include <memory>
#include <optional>
#include <string>

#define ADVANCE_ON_TRUE true
#define ADVANCE_ON_FALSE true
#define NO_ADVANCE_ON_TRUE false
#define NO_ADVANCE_ON_FALSE false

using std::optional;
using std::string;
using std::unique_ptr;

class Parser {

private:
  Scanner &scanner_;
  Logger &logger_;
  unique_ptr<const Token> curr_token_;
  unique_ptr<const Token> next_token_;

public:
  explicit Parser(Scanner &scanner, Logger &logger)
      : scanner_(scanner), logger_(logger) {};
  ~Parser() = default;
  void parse();
};

#endif // OBERON0C_PARSER_H
