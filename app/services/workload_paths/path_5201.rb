# frozen_string_literal: true

module WorkloadPaths
  class Path5201
    INDEX = 5201
    MODEL_OFFSETS = [150, 96, 84, 55, 0, 141, 76, 48].freeze
    SALT = 20532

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
