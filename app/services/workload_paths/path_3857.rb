# frozen_string_literal: true

module WorkloadPaths
  class Path3857
    INDEX = 3857
    MODEL_OFFSETS = [172, 56, 149, 97, 179, 91].freeze
    SALT = 76633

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
