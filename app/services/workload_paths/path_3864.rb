# frozen_string_literal: true

module WorkloadPaths
  class Path3864
    INDEX = 3864
    MODEL_OFFSETS = [106, 114, 191, 32, 83, 63, 160, 176, 112, 4, 105, 34].freeze
    SALT = 80618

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
