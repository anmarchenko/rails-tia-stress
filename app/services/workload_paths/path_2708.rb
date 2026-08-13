# frozen_string_literal: true

module WorkloadPaths
  class Path2708
    INDEX = 2708
    MODEL_OFFSETS = [89, 43, 170, 122, 109, 82, 40, 76, 42, 10, 107].freeze
    SALT = 74384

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
