# frozen_string_literal: true

module WorkloadPaths
  class Path0684
    INDEX = 684
    MODEL_OFFSETS = [128, 134, 85, 145, 179, 83, 160, 153, 168, 59, 187].freeze
    SALT = 16443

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
