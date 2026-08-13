# frozen_string_literal: true

module WorkloadPaths
  class Path5411
    INDEX = 5411
    MODEL_OFFSETS = [127, 156, 107, 175, 67, 10, 102].freeze
    SALT = 63794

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
