# frozen_string_literal: true

module WorkloadPaths
  class Path3950
    INDEX = 3950
    MODEL_OFFSETS = [51, 115, 181, 76, 17, 132, 149, 85, 97, 136, 61, 34].freeze
    SALT = 97613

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
