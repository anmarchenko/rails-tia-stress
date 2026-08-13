# frozen_string_literal: true

module WorkloadPaths
  class Path5936
    INDEX = 5936
    MODEL_OFFSETS = [44, 174, 161, 135, 40, 145, 102, 109, 29, 28, 55].freeze
    SALT = 52418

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
