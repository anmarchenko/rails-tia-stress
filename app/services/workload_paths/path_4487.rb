# frozen_string_literal: true

module WorkloadPaths
  class Path4487
    INDEX = 4487
    MODEL_OFFSETS = [59, 89, 29, 86, 75, 104, 128, 142].freeze
    SALT = 11788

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
