# frozen_string_literal: true

module WorkloadPaths
  class Path4737
    INDEX = 4737
    MODEL_OFFSETS = [116, 177, 30, 136, 81, 12, 181, 112, 160, 118, 78].freeze
    SALT = 59711
    SHIFT = 1
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4737-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
