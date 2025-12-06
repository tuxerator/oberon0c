#ifndef OBERON0C_MODULENODE_H
#define OBERON0C_MODULENODE_H

#include "DeclarationSequenceNode.h"
#include "Node.h"
#include "scanner/Token.h"

using std::string;

class ModuleNode final : public Node {
public:
  ModuleNode(const FilePos &pos) : Node(NodeType::module, pos) {}
  ~ModuleNode() override = default;

  void accept(NodeVisitor &visitor) override {};
  void print(std::ostream &stream) const override {};

  string ident;
  unique_ptr<DeclarationSequenceNode> declaration_sequence;
};

#endif // OBERON0C_MODULENODE_H
