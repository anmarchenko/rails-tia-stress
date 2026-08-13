# frozen_string_literal: true

module WorkloadPaths
  class Path6547
    INDEX = 6547
    MODEL_OFFSETS = [146, 119, 22, 145, 167, 38, 60, 32, 20, 194, 134].freeze
    SALT = 11189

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
