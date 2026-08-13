# frozen_string_literal: true

module WorkloadPaths
  class Path5379
    INDEX = 5379
    MODEL_OFFSETS = [155, 177, 100, 158, 153, 30, 39, 178, 83, 161, 112, 47].freeze
    SALT = 86365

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
