# frozen_string_literal: true

module WorkloadPaths
  class Path1676
    INDEX = 1676
    MODEL_OFFSETS = [172, 10, 63, 122, 75, 155, 35, 140, 121, 18].freeze
    SALT = 39557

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
