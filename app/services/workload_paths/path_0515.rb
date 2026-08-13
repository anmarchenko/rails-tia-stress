# frozen_string_literal: true

module WorkloadPaths
  class Path0515
    INDEX = 515
    MODEL_OFFSETS = [187, 168, 114, 130, 192, 33, 112].freeze
    SALT = 14481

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
