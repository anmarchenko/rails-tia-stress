# frozen_string_literal: true

module WorkloadPaths
  class Path0025
    INDEX = 25
    MODEL_OFFSETS = [62, 99, 22, 132, 91, 44, 152, 173, 24].freeze
    SALT = 81456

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
