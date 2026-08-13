# frozen_string_literal: true

module WorkloadPaths
  class Path6753
    INDEX = 6753
    MODEL_OFFSETS = [107, 155, 2, 19, 152, 73, 131, 65, 100, 169, 192].freeze
    SALT = 46319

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
