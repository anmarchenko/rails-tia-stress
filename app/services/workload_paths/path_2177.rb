# frozen_string_literal: true

module WorkloadPaths
  class Path2177
    INDEX = 2177
    MODEL_OFFSETS = [29, 142, 22, 176, 132].freeze
    SALT = 78584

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
