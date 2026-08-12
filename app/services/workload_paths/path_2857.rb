# frozen_string_literal: true

module WorkloadPaths
  class Path2857
    INDEX = 2857
    MODEL_OFFSETS = [55, 12, 0, 139, 56, 168, 10, 9, 122, 77, 7, 158].freeze
    SALT = 72248
    SHIFT = 5
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2857-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
