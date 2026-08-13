# frozen_string_literal: true

module WorkloadPaths
  class Path3030
    INDEX = 3030
    MODEL_OFFSETS = [147, 155, 185, 3, 161, 186, 135, 111, 5, 29, 81, 42].freeze
    SALT = 48685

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
