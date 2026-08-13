# frozen_string_literal: true

module WorkloadPaths
  class Path2029
    INDEX = 2029
    MODEL_OFFSETS = [28, 150, 134, 74, 170, 167, 93, 12, 177, 159].freeze
    SALT = 10517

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
