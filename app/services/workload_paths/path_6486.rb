# frozen_string_literal: true

module WorkloadPaths
  class Path6486
    INDEX = 6486
    MODEL_OFFSETS = [153, 150, 111, 107, 85, 4, 30, 54, 170].freeze
    SALT = 76648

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
