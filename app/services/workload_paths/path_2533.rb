# frozen_string_literal: true

module WorkloadPaths
  class Path2533
    INDEX = 2533
    MODEL_OFFSETS = [87, 92, 111, 66, 42, 132, 44, 97, 156].freeze
    SALT = 38687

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
