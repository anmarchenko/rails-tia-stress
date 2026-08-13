# frozen_string_literal: true

module WorkloadPaths
  class Path5633
    INDEX = 5633
    MODEL_OFFSETS = [54, 32, 155, 108, 122, 52, 101, 15].freeze
    SALT = 81841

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
