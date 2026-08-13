# frozen_string_literal: true

module WorkloadPaths
  class Path6154
    INDEX = 6154
    MODEL_OFFSETS = [63, 138, 188, 131, 102, 111, 153, 115, 194, 44].freeze
    SALT = 56028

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
