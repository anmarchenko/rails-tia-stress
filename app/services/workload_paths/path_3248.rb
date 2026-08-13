# frozen_string_literal: true

module WorkloadPaths
  class Path3248
    INDEX = 3248
    MODEL_OFFSETS = [47, 39, 15, 164, 193, 131, 65, 114, 3].freeze
    SALT = 56201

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
