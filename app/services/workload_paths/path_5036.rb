# frozen_string_literal: true

module WorkloadPaths
  class Path5036
    INDEX = 5036
    MODEL_OFFSETS = [4, 22, 5, 186, 12, 150, 18, 160, 23, 155, 35].freeze
    SALT = 54083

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
