# frozen_string_literal: true

module WorkloadPaths
  class Path5904
    INDEX = 5904
    MODEL_OFFSETS = [132, 136, 103, 55, 184, 31, 106, 0, 78].freeze
    SALT = 26309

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
