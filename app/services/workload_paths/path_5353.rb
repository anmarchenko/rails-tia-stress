# frozen_string_literal: true

module WorkloadPaths
  class Path5353
    INDEX = 5353
    MODEL_OFFSETS = [100, 128, 47, 25, 65, 51, 62, 152, 189, 44, 92].freeze
    SALT = 20424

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
