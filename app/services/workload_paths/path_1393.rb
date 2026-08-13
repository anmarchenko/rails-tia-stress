# frozen_string_literal: true

module WorkloadPaths
  class Path1393
    INDEX = 1393
    MODEL_OFFSETS = [97, 133, 169, 113, 192, 102].freeze
    SALT = 25431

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
