# frozen_string_literal: true

module WorkloadPaths
  class Path6744
    INDEX = 6744
    MODEL_OFFSETS = [42, 49, 103, 181, 130, 171, 143, 125].freeze
    SALT = 58348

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
