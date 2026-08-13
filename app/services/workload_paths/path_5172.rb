# frozen_string_literal: true

module WorkloadPaths
  class Path5172
    INDEX = 5172
    MODEL_OFFSETS = [198, 3, 163, 103, 139, 171, 143, 199, 152, 41, 175].freeze
    SALT = 33426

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
