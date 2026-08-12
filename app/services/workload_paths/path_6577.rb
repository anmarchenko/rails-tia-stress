# frozen_string_literal: true

module WorkloadPaths
  class Path6577
    INDEX = 6577
    MODEL_OFFSETS = [62, 82, 157, 176, 89, 109, 84, 172].freeze
    SALT = 84990
    SHIFT = 4
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6577-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
