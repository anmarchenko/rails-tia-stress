# frozen_string_literal: true

module WorkloadPaths
  class Path3289
    INDEX = 3289
    MODEL_OFFSETS = [119, 146, 159, 170, 148, 199, 88, 97].freeze
    SALT = 69292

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
