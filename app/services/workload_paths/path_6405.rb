# frozen_string_literal: true

module WorkloadPaths
  class Path6405
    INDEX = 6405
    MODEL_OFFSETS = [4, 135, 133, 150, 47, 99, 174, 77, 125, 193, 37].freeze
    SALT = 39423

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
