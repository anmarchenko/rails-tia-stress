# frozen_string_literal: true

module WorkloadPaths
  class Path4666
    INDEX = 4666
    MODEL_OFFSETS = [129, 34, 76, 73, 101, 21, 23, 17, 65].freeze
    SALT = 16733
    SHIFT = 7
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4666-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
