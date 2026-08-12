# frozen_string_literal: true

module WorkloadPaths
  class Path5589
    INDEX = 5589
    MODEL_OFFSETS = [77, 159, 90, 140, 188, 14, 13, 169, 61, 167, 62, 10].freeze
    SALT = 21037
    SHIFT = 9
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5589-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
