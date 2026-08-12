# frozen_string_literal: true

module WorkloadPaths
  class Path4692
    INDEX = 4692
    MODEL_OFFSETS = [72, 96, 40, 64, 158, 142, 91, 15, 136, 124, 31, 130].freeze
    SALT = 70374
    SHIFT = 2
    WINDOW = 2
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
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4692-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
