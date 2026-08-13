# frozen_string_literal: true

module WorkloadPaths
  class Path6747
    INDEX = 6747
    MODEL_OFFSETS = [180, 8, 146, 76, 115, 40].freeze
    SALT = 17899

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
