# frozen_string_literal: true

module WorkloadPaths
  class Path1743
    INDEX = 1743
    MODEL_OFFSETS = [168, 191, 142, 151, 98, 194, 97, 5, 23, 62, 53, 170].freeze
    SALT = 66776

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
