# frozen_string_literal: true

module WorkloadPaths
  class Path4404
    INDEX = 4404
    MODEL_OFFSETS = [117, 66, 133, 3, 16, 63, 129, 55, 57, 145, 31, 161].freeze
    SALT = 67560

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
