# frozen_string_literal: true

module WorkloadPaths
  class Path4891
    INDEX = 4891
    MODEL_OFFSETS = [128, 90, 198, 11, 179, 3, 1, 115, 143].freeze
    SALT = 57108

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
