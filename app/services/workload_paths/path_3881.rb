# frozen_string_literal: true

module WorkloadPaths
  class Path3881
    INDEX = 3881
    MODEL_OFFSETS = [108, 122, 80, 153, 173, 154, 41, 84].freeze
    SALT = 55708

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
