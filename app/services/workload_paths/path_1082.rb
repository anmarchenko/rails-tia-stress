# frozen_string_literal: true

module WorkloadPaths
  class Path1082
    INDEX = 1082
    MODEL_OFFSETS = [186, 81, 71, 15, 174, 102, 172].freeze
    SALT = 73030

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
