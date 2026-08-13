# frozen_string_literal: true

module WorkloadPaths
  class Path6028
    INDEX = 6028
    MODEL_OFFSETS = [177, 136, 131, 27, 143, 144, 199, 59].freeze
    SALT = 26558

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
