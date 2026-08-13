# frozen_string_literal: true

module WorkloadPaths
  class Path4146
    INDEX = 4146
    MODEL_OFFSETS = [64, 35, 36, 168, 118, 145, 14, 165, 156].freeze
    SALT = 19040

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
