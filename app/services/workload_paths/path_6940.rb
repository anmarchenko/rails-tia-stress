# frozen_string_literal: true

module WorkloadPaths
  class Path6940
    INDEX = 6940
    MODEL_OFFSETS = [43, 159, 139, 45, 113, 152, 56, 82, 70, 138, 96, 117].freeze
    SALT = 63338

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
