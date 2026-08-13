# frozen_string_literal: true

module WorkloadPaths
  class Path4695
    INDEX = 4695
    MODEL_OFFSETS = [48, 53, 63, 185, 72, 94].freeze
    SALT = 81776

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
