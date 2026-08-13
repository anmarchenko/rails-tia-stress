# frozen_string_literal: true

module WorkloadPaths
  class Path6398
    INDEX = 6398
    MODEL_OFFSETS = [159, 49, 36, 150, 192, 197, 11, 32].freeze
    SALT = 25086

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
