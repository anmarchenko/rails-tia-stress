# frozen_string_literal: true

module WorkloadPaths
  class Path6380
    INDEX = 6380
    MODEL_OFFSETS = [78, 179, 54, 29, 109, 187, 94, 77, 159].freeze
    SALT = 74006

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
