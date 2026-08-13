# frozen_string_literal: true

module WorkloadPaths
  class Path6554
    INDEX = 6554
    MODEL_OFFSETS = [153, 165, 137, 135, 93, 167, 141, 88].freeze
    SALT = 61326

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
